From: "starr-dusT" <starr-dusT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install gnomeExtensions package attribute is missing
Date: Sun, 04 Aug 2024 06:49:19 +0000
Message-ID: <332110.c2267372540@nixpkgs.nixlore.dev>
In-Reply-To: <332110@nixpkgs.nixlore.dev>
References: <332110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332110#issuecomment-2267372540
X-GitHub-Login: starr-dusT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the response @eclairevoyant!

Turns out it had to do with another overlay that was breaking my gnomeExtensions for some reason.

I initially had:
```
self: super: {
  gnomeExtensions.focus-changer = super.gnomeExtensions.focus-changer.overrideAttrs (old: {
   src = super.fetchFromGitHub {
      owner = "martinhjartmyr";
      repo = "gnome-shell-extension-focus-changer";
      rev = "...";
      sha256 = "...";
    };
  });
}
```

changing that to this fixed the issue:
```
self: super: {
  gnomeExtensions = super.gnomeExtensions // {
    focus-changer = super.gnomeExtensions.focus-changer.overrideAttrs (old: { 
      src = super.fetchFromGitHub { 
        owner = "martinhjartmyr"; 
        repo = "gnome-shell-extension-focus-changer"; 
        rev = "..."; 
        sha256 = "...";
      }; 
    }); 
  };
}
```

My nix-fu isn't the best so not exactly sure why the initial overlay was a problem, but thought I'd leave this here in case someone else manages to do the same thing.
