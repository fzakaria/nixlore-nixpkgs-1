From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 18:33:24 +0000
Message-ID: <354543.rc1835484573@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835446892@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835446892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835484573
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerd-fonts/update.js b/pkgs/by-name/ne/nerd-fonts/update.js
> @@ -0,0 +1,72 @@
> [...]
> +            pname: pname,
> +            attrName: convertAttrName(pname),
> +            dirName: font.patchedName.replaceAll(/\s+/gu, ""),
> +            version: convertVersion(font.version, releaseInfo.published_at.split("T")[0]),
> +            longDescription: font.description,
> +            license: font.licenseId,
> +            url: url,
> +            sha256: sha256,

> Urh... According to [SIL Open Font License](https://openfontlicense.org/):
> 
> > [If the font has RFNs you may need to change the font name (both internal name fields and anything a user might see) to avoid using any RFNs.
> > ](https://openfontlicense.org/how-to-modify-ofl-fonts/)
> 
> > [If any RFNs are declared for a font, then Modified Version(s) of that font made by anyone other than the copyright holder cannot use those RFNs in the font name.](https://openfontlicense.org/ofl-reserved-font-names/)
> 
> So I think "for configuration files" might not be the intended usage of RFNs. And it might even be expected not to use these names at all except for copyright declarations.

What? How is that related to licensing? I don't get it. Almost every program that can customize its fonts is using this RFN in their configuration files. Examples include:

- Alacritty (terminal emulator): https://alacritty.org/config-alacritty.html#font
- [Qalculate-gtk](https://github.com/Qalculate/qalculate-gtk): Can't prove that from the source code, but can quote my personal configuration file:
  `custom_application_font=Source Sans 3 11`
- `mlterm`: https://github.com/arakiken/mlterm/blob/rel-3_9_1/etc/aafont

Or did I understand the term RFN incorrectly?
