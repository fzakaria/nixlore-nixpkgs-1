From: "threddast" <threddast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coredns: assign an optional priority variable to externalPlugins
Date: Thu, 05 Dec 2024 14:15:06 +0000
Message-ID: <361821.c2520443482@nixpkgs.nixlore.dev>
In-Reply-To: <361821@nixpkgs.nixlore.dev>
References: <361821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361821#issuecomment-2520443482
X-GitHub-Login: threddast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this with

```
externalPlugins = [
    {
      name = "tailscale";
      repo = "github.com/damomurf/coredns-tailscale";
      version = "d42c032feb511709cc51c9e22037561073ecbe26";
    }
    {
      name = "mdns";
      repo = "github.com/openshift/coredns-mdns";
      version = "latest";
      priority=3;
    }
    {
      name = "meshname";
      repo = "github.com/zhoreeq/coredns-meshname";
      version = "latest";
      priority = 2;
    }
```
resulting `plugin.cfg`:

```
tailscale:github.com/damomurf/coredns-tailscale
# Directives are registered in the order they should be executed.
meshname:github.com/zhoreeq/coredns-meshname
#
mdns:github.com/openshift/coredns-mdns
# Ordering is VERY important. Every plugin will feel the effects of all other
# plugin below (after) them during a request, but they must not care what plugin
# above them are doing.
```
