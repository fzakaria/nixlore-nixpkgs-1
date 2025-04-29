From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_fprint_grosshack: init at 0.3.0
Date: Tue, 29 Apr 2025 20:56:10 +0000
Message-ID: <402506.rc2067418472@nixpkgs.nixlore.dev>
In-Reply-To: <402506.patch.96cf614ce296@nixpkgs.nixlore.dev>
References: <402506@nixpkgs.nixlore.dev> <402506.patch.96cf614ce296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402506#discussion_r2067418472
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_fprint_grosshack/package.nix b/pkgs/by-name/pa/pam_fprint_grosshack/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
> +    PKG_CONFIG_DBUS_1_DATADIR = "${placeholder "out"}/share";
> +  };
> +
> +  meta = {
> +    description = "PAM Fprint module which implements the simultaneous password and fingerprint behaviour";
> +    homepage = "https://gitlab.com/mishakmak/pam-fprint-grosshack";
> +    license = lib.licenses.gpl2Only;

this should be plus based on this part at the top of each source file `either version 2 of the License, or (at your option) any later version`
```suggestion
    license = lib.licenses.gpl2Plus;
```
