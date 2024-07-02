From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pass: add tail extension
Date: Tue, 02 Jul 2024 11:49:18 +0000
Message-ID: <322735.rc1662376078@nixpkgs.nixlore.dev>
In-Reply-To: <322735.rc1661921979@nixpkgs.nixlore.dev>
References: <322735@nixpkgs.nixlore.dev> <322735.rc1661921979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322735#discussion_r1662376078
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/tail.nix b/pkgs/tools/security/pass/extensions/tail.nix
> @@ -0,0 +1,30 @@
> [...]
> +  dontBuild = true;
> +
> +  installFlags = [
> +    "PREFIX=$(out)"
> +    "BASHCOMPDIR=$(out)/share/bash-completion/completions"
> +  ];
> +
> +  meta = with lib; {

I added it because if not, I would have to repeat it on each attribute:

```nix
  meta = {
    description = "A pass extension to avoid printing the password to the console";
    homepage = "https://github.com/palortoff/pass-extension-tail";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ pablito2020 ];
    platforms = lib.platforms.unix;
  };
```

So I thought that adding it made the code "cleaner":

```nix 
meta = with lib; {
    description = "A pass extension to avoid printing the password to the console";
    homepage = "https://github.com/palortoff/pass-extension-tail";
    license = licenses.gpl3;
    maintainers = with maintainers; [ pablito2020 ];
    platforms = platforms.unix;
};

```

I can agree with the "with maintainers" one.
