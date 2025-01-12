From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sun, 12 Jan 2025 22:14:28 +0000
Message-ID: <342138.rc1912549004@nixpkgs.nixlore.dev>
In-Reply-To: <342138.patch.3c04dffb094b@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev> <342138.patch.3c04dffb094b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138#discussion_r1912549004
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
> @@ -0,0 +1,120 @@
> [...]
> +      a.succeed("echo plaincontent > /var/lib/syncthing/bar/plainname")
> +
> +      # B should be able to decrypt, check that content of file matches
> +      b.wait_for_file("/var/lib/syncthing/bar/plainname")
> +      b.succeed("grep plaincontent /var/lib/syncthing/bar/plainname")
> +
> +      # Bar on C is untrusted, check that content is not in cleartext
> +      c.fail("grep -R plaincontent /var/lib/syncthing/bar")

This could fail if the file doesn't exist. I'd suggest something like this:

```suggestion
      assert "plaincontent" not in c.succeed("cat /var/lib/syncthing/bar")
```
