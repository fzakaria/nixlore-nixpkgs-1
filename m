From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 28 May 2024 03:00:15 +0000
Message-ID: <287923.c2134267634@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2134267634
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `serverConfig` isn't able to handle >4 levels of nesting. I'm getting this error:
> 
> ```
> error: evaluation aborted with the following error message: 'generators.mkValueStringDefault: attrsets not supported: {
>    CategorySavePathChanged = false;
>    DefaultSavePathChanged = false;
>  }'
> ```

I know its ugly / non ideal / not a proper solution, but in the meantime you can simply add the `\` yourself like so.
```
  gendeepINI {
    one = {
      two = {
        "three\\four" = "yes";
      };
    };
  }
```
