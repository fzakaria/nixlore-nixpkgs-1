From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Thu, 19 Sep 2024 12:10:29 +0000
Message-ID: <314248.rc1766719003@nixpkgs.nixlore.dev>
In-Reply-To: <314248.patch.3049c67f7369@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.patch.3049c67f7369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1766719003
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/merge-ut-dictionaries/package.nix b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  nativeBuildInputs = [ python3 ];
> +
> +  preConfigure =
> +    if (dictionaries == [ ]) then
> +      throw "merge-ut-dictionaries needs at least one dictionary"
> +    else
> +      ''

Not a blocker: to a code reader it might be nice to be told the conditions for the arguments as soon as possible, for code locality and so on. How about this?

```suggestion

assert lib.assertMsg (dictionaries != [ ]) "merge-ut-dictionaries needs at least one dictionary.";

stdenvNoCC.mkDerivation {
  pname = "merge-ut-dictionaries";
  version = "0-unstable-2024-08-28";

  src = fetchFromGitHub {
    owner = "utuhiro78";
    repo = "merge-ut-dictionaries";
    rev = "9cacaadfc4a199914726687ad6545bfd7152c001";
    hash = "sha256-AdcwXl+33pyN8Q95EDNwMps3ObCzys8nicege6yeRk8=";
  };

  nativeBuildInputs = [ python3 ];

  preConfigure = ''
```
