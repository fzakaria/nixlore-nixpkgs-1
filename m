From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 11:02:36 +0000
Message-ID: <379731.c2930068112@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2930068112
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Forget the part I added on defaulting to a config value, I forgot this was not possible.
> 
> That's entirely possible. However you need to add `defaultText` so that it is displayed correctly in the manual. IIRC the manual will complain you are referencing a `config` attr if you forget to do this.
> 
> Example:
> 
> ```nix
> foo = lib.mkOption {
>   default = config.bar;
>   defaultText = lib.literalExpression "config.bar";
> }
> ```
> 
> or
> 
> ```nix
> foo = lib.mkOption {
>   default = config.bar;
>   defaultText = lib.literalMD "[](#opt-bar)";
> }
> ```

Thanks :) defaulted the `gcr-ssh-agent.enable` option to `gnome.gnome-keyring.enable` and mentioned it in the release notes.
