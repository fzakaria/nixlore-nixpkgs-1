From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging browser extensions?
Date: Tue, 01 Jul 2025 07:35:51 +0000
Message-ID: <421408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421408
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I see a bunch of extensions for a program such as vscode, I don't see any for browsers. Why is that?

Let's take 7tv for example.
While this extension is easy to install in chomium since it's [still available](https://chromewebstore.google.com/detail/7tv/ammjkodgmmoknidbanneddgankgfejfh) in their extension store, on firefox, it's [nowhere to be found](https://addons.mozilla.org/en-GB/firefox/search/?q=7tv), even tho it was available in the past.
This makes it such that users have to [manually install](https://github.com/SevenTV/Extension/releases) the desired extension and that's in the case it offers a browser installable package.

Can browser extensions be packaged for nixos? and if so, will that make it rebuild the whole browser or can it be introduced into an [ending phase](https://nixos.org/manual/nixpkgs/stable/#ssec-fixup-phase) to not make it do that, since normally, adding extensions is done after installing the browser.

And it could be implemented just like for vscode
```
programs.vscode = {
  enable = true;
  extensions = with pkgs.vscode-extensions; [
    dracula-theme.theme-dracula
    vscodevim.vim
    yzhang.markdown-all-in-one
  ];
};
```

This would also be good for improving reproducibility so that extensions don't automatically update like they default to; something more similar to what mullvad does with its extensions.

![Image](https://github.com/user-attachments/assets/6e2447b0-9dda-454d-bfe8-6c79b2b8b5ac)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421408
