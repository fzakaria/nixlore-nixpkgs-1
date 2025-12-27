From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: Add hairpin functionality for dmz host
Date: Sat, 27 Dec 2025 23:11:23 +0000
Message-ID: <315974.r3614458961@nixpkgs.nixlore.dev>
In-Reply-To: <315974@nixpkgs.nixlore.dev>
References: <315974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315974#pullrequestreview-3614458961
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This really needs tests to go along with it, it's very easy to get it slightly wrong or have a future change break this without realizing.

In particular I'd want to see this interact correctly with other port forwards; ex:

```nix
{
  networking.nat.dmzHost = "10.0.0.1";
  networking.nat.forwardPorts = [ {
    sourcePort = 80;
    proto = "tcp";
    destination = "10.0.0.2";
  } ];
}
```

And then make sure connections to pubIP:80 go to 10.0.0.2 and connections to pubIP:1234 go to 10.0.0.1
