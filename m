From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-alertmanager-receiver: init at 2025.2.19
Date: Mon, 24 Feb 2025 10:24:37 +0000
Message-ID: <384720.rc1967361827@nixpkgs.nixlore.dev>
In-Reply-To: <384720.patch.166152526e86@nixpkgs.nixlore.dev>
References: <384720@nixpkgs.nixlore.dev> <384720.patch.166152526e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384720#discussion_r1967361827
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGoModule.override { go = go_1_24; } rec {
> +  pname = "matrix-alertmanager-receiver";
> +  version = "2025.2.19";
> +
> +  src = fetchFromGitHub {
> +    owner = "metio";
> +    repo = pname;
> +    tag = "${version}";

```suggestion
    tag = version;
```
No need for string interpolation here.
