From: "fchaix" <fchaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gruvbox-plus-icons: dead links for some icons
Date: Sun, 09 Mar 2025 20:31:02 +0000
Message-ID: <388522.c2709053922@nixpkgs.nixlore.dev>
In-Reply-To: <388522@nixpkgs.nixlore.dev>
References: <388522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388522#issuecomment-2709053922
X-GitHub-Login: fchaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this solves the issue, but it is a bit of a hack...
```
nixpkgs.overlays = [
    (self: super: {
      gruvbox-plus-icons = super.gruvbox-plus-icons.overrideAttrs (oldAttrs: {
        postFixup = ''
          find $out/share/icons/Gruvbox-Plus-Dark -xtype l -delete
        '';
      });
    })
  ];
```
