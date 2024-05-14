From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Color Palette Not Showing Colors
Date: Tue, 14 May 2024 17:03:04 +0000
Message-ID: <311693.c2110716389@nixpkgs.nixlore.dev>
In-Reply-To: <311693@nixpkgs.nixlore.dev>
References: <311693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311693#issuecomment-2110716389
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was recently messing around with themes and encountered the exact same issue in rnote.
Using the adw-gtk3 package, gtk-4.0/gtk.css imports gtk-3.0/libadwaita.css which has a rule that makes buttons very transparent, most likely dracula-theme and other themes do it similarly:
```css
button {
  background-color: alpha(currentColor, 0.1);
}
```
My workaround was removing libadwaita.css, seeming this resulted in no visual change except the brush colors being visible instead of being very transparent.

But yes, this is not the best place to report it. Since it happens with multiple themes, probably an rnote issue.
