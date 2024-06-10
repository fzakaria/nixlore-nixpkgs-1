From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: rocksdb as default storage
Date: Mon, 10 Jun 2024 19:35:29 +0000
Message-ID: <315908.c2159145262@nixpkgs.nixlore.dev>
In-Reply-To: <315908@nixpkgs.nixlore.dev>
References: <315908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315908#issuecomment-2159145262
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stateVersion criterion allows systems which have already been initialised
on the sqlite+fs backends to continue working without disruption.

Since this PR was merged after the release of 24.05, it was too late to set
it to this version.

This is only affecting the default settings and not custom configuration
that might have already been applied.

Migration to the new backend is completely optional, and is actually a
pretty heavy operation, which I think should not be done automatically or
implicitly.

Manual migration to match the new defaults is nevertheless possible by
exporting all data, then adding the following settings, then importing back,
without modifying the global stateVersion (something that should not be
done):

```nix
{
  services.stalwart-mail.settings = {
    db.type = "rocksdb";
	db.path = "/var/lib/stalwart-mail/db";
	db.compression = "lz4";
	storage.blob = "db";
  };
}
```
