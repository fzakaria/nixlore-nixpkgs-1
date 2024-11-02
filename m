From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vscode-fhs` starts with wmclass set as `code-url-handler`
Date: Sat, 02 Nov 2024 20:05:31 +0000
Message-ID: <344035.c2453113223@nixpkgs.nixlore.dev>
In-Reply-To: <344035@nixpkgs.nixlore.dev>
References: <344035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344035#issuecomment-2453113223
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on kde, you can override the desktop file with a window rule to make it group with the pinned icon properly.
> 
> @griffi-gh can you please elaborate on how to do that?

@onnyyonn 
![image](https://github.com/user-attachments/assets/225b65a1-222e-4255-a46b-16960ab4c007)
Create a window rule like this
Set desktop file name to vscode's `.../share/applications/code.desktop` (in my case, `/etc/profiles/per-user/user/share/applications/code.desktop`)

or, with plasma-manager:
```nix
    {
      description = "vscode-desktop-file";
      match.window-class = "code code-url-handler";
      apply.desktopfile = "/etc/profiles/per-user/user/share/applications/code.desktop";
    }
```
you may want to use actually specify path to the vscode package instead of hard-coding it tho!
