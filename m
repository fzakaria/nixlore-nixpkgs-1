From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.emojis: init at 0.7.0
Date: Sat, 22 Mar 2025 22:53:15 +0000
Message-ID: <390828.rc2008966823@nixpkgs.nixlore.dev>
In-Reply-To: <390828.rc2001528585@nixpkgs.nixlore.dev>
References: <390828@nixpkgs.nixlore.dev> <390828.rc2001528585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390828#discussion_r2008966823
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  disabled = pythonOlder "3.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "alexandrevicenzi";
> +    repo = "emojis";
> +    tag = "v0.7.0";

Hardcoding the version here is certainly unusual.

```
> rg ' (rev|tag) =.+' | rg -v 'version' | rg -v '"[0-9a-f]{40}"' | wc -l
882
> rg ' (rev|tag) =.+' | rg '(version)|("[0-9a-f]{40}")' | wc -l
23865
```
