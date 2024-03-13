From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My shells print spurious "10;rgb:ffff/ffff/ffff11;rgb:0000/0000/0000" sequences for no apparent reason
Date: Wed, 13 Mar 2024 13:20:54 +0000
Message-ID: <295359.c1994393096@nixpkgs.nixlore.dev>
In-Reply-To: <295359@nixpkgs.nixlore.dev>
References: <295359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295359#issuecomment-1994393096
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for information, @yunfachi! I have added the following snippet to my `configuration.nix` to remedy the issue:

~~~
nixpkgs.config.packageOverrides = pkgs: {
  rxvt-unicode-unwrapped =
    let fix-osc-response = pkgs.fetchpatch {
          name = "fix-osc-responses-with-7-bit-st.patch";
          url = "https://github.com/exg/rxvt-unicode/commit/417b540d6dba67d440e3617bc2cf6d7cea1ed968.patch";
          sha256 = "hnRfQc4jPiBrm06nJ3I7PHdypUc3jwnIfQV3uMYz+/Y=";
        };
    in
      pkgs.rxvt-unicode-unwrapped.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [fix-osc-response];
      });
};
~~~
