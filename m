From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: wrong layout order
Date: Tue, 19 Nov 2024 13:40:20 +0000
Message-ID: <357216.c2485753833@nixpkgs.nixlore.dev>
In-Reply-To: <357216@nixpkgs.nixlore.dev>
References: <357216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357216#issuecomment-2485753833
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so reading through the [docs](https://gethomepage.dev/configs/settings/#tabs), most of the `layout` examples show a map, rather than a *list of maps* like in your config.

What happens if you do something like this:

```nix
{
  settings = {
    # ...

    layout =
      let
        hostLayout = {
          icon = "mdi-server";
          style = "row";
          columns = 3;
          initiallyCollapsed = true;
        };
      in
      {
        "Services" = {
          icon = "mdi-tools";
          style = "row";
          columns = 1;
        };

        "Network" = {
          icon = "mdi-network";
          style = "row";
          columns = 4;
          useEqualHeights = true;
        };
        "barebonej3160" = hostLayout;
        "minisforumhm80" = hostLayout;
      };
  };
}
```
