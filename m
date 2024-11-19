From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: wrong layout order
Date: Tue, 19 Nov 2024 10:35:51 +0000
Message-ID: <357216.c2485317718@nixpkgs.nixlore.dev>
In-Reply-To: <357216@nixpkgs.nixlore.dev>
References: <357216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357216#issuecomment-2485317718
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I think you're just nested one layer too deep? Try something like:

```nix
services.homepage-dashboard = {
  settings = {
    # Settings here
  };
  services = [
    {
      "Services" = {
        icon = "mdi-tools";
        style = "row";
        columns = 1;
      };
    }
    {
      "Network" = {
        icon = "mdi-network";
        style = "row";
        columns = 4;
        useEqualHeights = true;
      };
    }
  ];
};
```
