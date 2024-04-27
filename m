From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] energyplus: init at 24.1.0
Date: Sat, 27 Apr 2024 15:54:39 +0000
Message-ID: <306971.rc1581850904@nixpkgs.nixlore.dev>
In-Reply-To: <306971.patch.813d93b2c9c6@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev> <306971.patch.813d93b2c9c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971#discussion_r1581850904
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/energyplus/package.nix b/pkgs/by-name/en/energyplus/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cp $out/lib/"${pname}-${version}" $out/bin/energyplus
> +  '';
> +
> +  # It might be desirable to do the fixup. According to the error message this would probably involve ${removeReferencesTo}/bin/remove-references-to ?
> +  dontFixup = true;
> +
> +  meta = with lib; {
> +    description = "EnergyPlus™ is a whole building energy simulation program that engineers, architects, and researchers use to model both energy consumption and water use in buildings. ";

The description must not end with a period (or any other punctuation mark) and it should not start with the package name. Additionally, it appears somewhat lengthy.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
meta.description must:
* **Be short**, just one sentence.
 * Be capitalized.
 * **Not start with the package name.**
   * More generally, it should not refer to the package name.
 * **Not end with a period** (or any punctuation for that matter).
 * Provide factual information.
   * Avoid subjective language.
