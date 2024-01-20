From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterfox: init at 119.0
Date: Sat, 20 Jan 2024 03:49:36 +0000
Message-ID: <268357.rc1460174833@nixpkgs.nixlore.dev>
In-Reply-To: <268357.patch.f0dbc9f3db0d@nixpkgs.nixlore.dev>
References: <268357@nixpkgs.nixlore.dev> <268357.patch.f0dbc9f3db0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268357#discussion_r1460174833
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/betterfox/default.nix b/pkgs/misc/betterfox/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "betterfox";
> +  version = "119.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "yokoffing";
> +    repo = "Betterfox";
> +    rev = version;

Consider using `finalAttrs`:

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "betterfox";
  version = "119.0";

  src = fetchFromGitHub {
    owner = "yokoffing";
    repo = "Betterfox";
    rev = finalAttrs.version;
```
