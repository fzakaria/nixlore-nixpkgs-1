From: "tvanbaak" <tvanbaak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulumi language plugin warning
Date: Wed, 24 Apr 2024 19:34:02 +0000
Message-ID: <285848.c2075695692@nixpkgs.nixlore.dev>
In-Reply-To: <285848@nixpkgs.nixlore.dev>
References: <285848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285848#issuecomment-2075695692
X-GitHub-Login: tvanbaak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pulumi-bin` includes a `pulumi` binary, which seems to make the warnings go away when I test it.

If we get the plugins packaged separately in the future, we'll have this problem again, but in the meantime it seems like there's a solution by just using the `pulumi` in `pkgs.pulumi-bin` instead of `pkgs.pulumi`.

EDIT: No, actually, for some reason _that_ `pulumi` doesn't work when I try to preview a stack:

```
error: It looks like the Pulumi SDK has not been installed. Have you run npm install or yarn install?
```

I am not sure what the difference is.
