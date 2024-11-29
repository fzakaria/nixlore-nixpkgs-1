From: "StanislausA" <StanislausA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migration to nerd-fonts fail
Date: Fri, 29 Nov 2024 13:41:36 +0000
Message-ID: <359731.c2507845633@nixpkgs.nixlore.dev>
In-Reply-To: <359731@nixpkgs.nixlore.dev>
References: <359731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359731#issuecomment-2507845633
X-GitHub-Login: StanislausA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Found the fix:
> 
> ```
> fonts.packages = with pkgs;
>   [
>     nerd-fonts.fira-mono
>   ];
> ```
> 
> I think this change in specification should be mentioned in the release notes.

some added direction fer da dawgs dem:
font name changes --> [pkgs/data/fonts/nerd-fonts/manifests/fonts.json](https://github.com/NixOS/nixpkgs/blob/de4dbc58fdeb84694d47d6c3f7b9f04a57cc4231/pkgs/data/fonts/nerd-fonts/manifests/fonts.json)

ie.
```
fonts.packages = [
    # from: (pkgs.nerd-fonts.override { fonts = [ "JetBrainsMono" ]; })
    # to: pkgs.nerd-fonts.jetbrains-mono
];
```
