From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: mtu setting for veths
Date: Tue, 13 Oct 2026 19:53:35 +0000
Message-ID: <406339.rc4263321464@nixpkgs.nixlore.dev>
In-Reply-To: <406339.patch.cb2741a81df8@nixpkgs.nixlore.dev>
References: <406339@nixpkgs.nixlore.dev> <406339.patch.cb2741a81df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406339#discussion_r4263321464
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-mtu.nix b/nixos/tests/containers-mtu.nix
> @@ -0,0 +1,120 @@
> [...]
> +    {
> +      # save some time compared to sequential starting
> +      # these containers eat basically zero resources anyway
> +      autoStart = true;
> +      privateNetwork = true;
> +      config = {
> +        networking.firewall.enable = false;
> +      };

```suggestion
        nix.daemon.enable = false;
      };
```
The test is now broken due to changes in #553728 in the mean-time. This change fixes it, though I'm not sure if there's a better way to do so. Thanks for writing a comprehensive test.
