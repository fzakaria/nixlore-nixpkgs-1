From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Mon, 05 Feb 2024 22:41:42 +0000
Message-ID: <286368.rc1479015463@nixpkgs.nixlore.dev>
In-Reply-To: <286368.patch.a9ae08ce3d8c@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev> <286368.patch.a9ae08ce3d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#discussion_r1479015463
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +let
> +  pname = "gerbolyze";
> +  version = "v3.1.7";
> +  src = fetchFromGitHub {
> +    owner = "jaseg";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-0iTelSlUJUafclRowwsUAoO44nc/AXaOKXnZKfKOIaE=";

```suggestion
  version = "3.1.7";

  src = fetchFromGitHub {
    owner = "jaseg";
    repo = "gerbolyze";
    rev = "v${version}";
    hash = "sha256-0iTelSlUJUafclRowwsUAoO44nc/AXaOKXnZKfKOIaE=";
```
