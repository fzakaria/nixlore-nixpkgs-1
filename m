From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: `The SUID sandbox helper binary was found, but is not configured correctly.`
Date: Fri, 30 May 2025 06:06:17 +0000
Message-ID: <412023.c2921325495@nixpkgs.nixlore.dev>
In-Reply-To: <412023@nixpkgs.nixlore.dev>
References: <412023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412023#issuecomment-2921325495
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following but with this, Linux stops booting after `Reached Graphical Target`:
```
  security.wrappers = {
    chrome-sandbox = {
      # setuid = true;
      owner = "root";
      group = "root";
      permissions = "4755";
      source = "${pkgs.brave}/opt/brave.com/brave/chrome-sandbox";
    };
  };
```
