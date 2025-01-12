From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sun, 12 Jan 2025 22:13:26 +0000
Message-ID: <342138.rc1912548778@nixpkgs.nixlore.dev>
In-Reply-To: <342138.patch.3c04dffb094b@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev> <342138.patch.3c04dffb094b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138#discussion_r1912548778
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
> @@ -0,0 +1,120 @@
> [...]
> +      b.wait_for_file("/var/lib/syncthing/bar")
> +      c.wait_for_file("/var/lib/syncthing/bar")
> +
> +      a.succeed("echo plaincontent > /var/lib/syncthing/bar/plainname")
> +
> +      # B should be able to decrypt, check that content of file matches
> +      b.wait_for_file("/var/lib/syncthing/bar/plainname")
> +      b.succeed("grep plaincontent /var/lib/syncthing/bar/plainname")

aPerhaps a bit stricter?

```suggestion
      assert "plaincontent" == b.succeed("cat /var/lib/syncthing/bar/plainname")
```

(not sure if there will be a trailing newline in there or not)
