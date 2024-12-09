From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Mon, 09 Dec 2024 04:46:55 +0000
Message-ID: <362481.c2526883086@nixpkgs.nixlore.dev>
In-Reply-To: <362481@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#issuecomment-2526883086
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco: I don't fully understand it either. All I can say for sure is that there is some interaction between `9226d4e` and temp file systems with labels. Reverting that commit, I can boot with

```
  fileSystems."/" = {
    label = "root";
    fsType = "tmpfs";
    options = [ "size=4G" ];
  };
```

after `9226d4e`, i need 

```
  fileSystems."/" = {
    fsType = "tmpfs";
    options = [ "size=4G" ];
  };
```
which is objectively correct per above discussion.
