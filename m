From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_fprint_grosshack: init at 0.3.0
Date: Wed, 30 Apr 2025 15:17:34 +0000
Message-ID: <402506.rc2068898577@nixpkgs.nixlore.dev>
In-Reply-To: <402506.patch.96cf614ce296@nixpkgs.nixlore.dev>
References: <402506@nixpkgs.nixlore.dev> <402506.patch.96cf614ce296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402506#discussion_r2068898577
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_fprint_grosshack/package.nix b/pkgs/by-name/pa/pam_fprint_grosshack/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "PAM Fprint module which implements the simultaneous password and fingerprint behaviour";
> +    homepage = "https://gitlab.com/mishakmak/pam-fprint-grosshack";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ agvantibo ];

with lib increase eval time and is best to avoid
```suggestion
  meta = with lib; {
    description = "PAM Fprint module which implements the simultaneous password and fingerprint behaviour";
    homepage = "https://gitlab.com/mishakmak/pam-fprint-grosshack";
    license = licenses.gpl2Plus;
    platforms = platforms.linux;
    maintainers = with maintainers; [ agvantibo ];
```
```suggestion
  meta = {
    description = "PAM Fprint module which implements the simultaneous password and fingerprint behaviour";
    homepage = "https://gitlab.com/mishakmak/pam-fprint-grosshack";
    license = lib.licenses.gpl2Plus;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ agvantibo ];
```
