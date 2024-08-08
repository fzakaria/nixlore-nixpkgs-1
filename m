From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Thu, 08 Aug 2024 07:52:23 +0000
Message-ID: <332183.rc1708874142@nixpkgs.nixlore.dev>
In-Reply-To: <332183.patch.81c0783c0e71@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev> <332183.patch.81c0783c0e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#discussion_r1708874142
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/containerd-config.nix b/nixos/tests/k3s/containerd-config.nix
> @@ -0,0 +1,58 @@
> [...]
> +      # wait until the node is ready
> +      machine.wait_until_succeeds(r"""kubectl wait --for='jsonpath={.status.conditions[?(@.type=="Ready")].status}=True' nodes/${nodeName}""")
> +      # test whether the config template file contains the magic comment
> +      out=machine.succeed("cat /var/lib/rancher/k3s/agent/etc/containerd/config.toml.tmpl")
> +      assert "MAGIC COMMENT" in out
> +      # test whether the config file contains the magic comment
> +      out=machine.succeed("cat /var/lib/rancher/k3s/agent/etc/containerd/config.toml")
> +      assert "MAGIC COMMENT" in out

```suggestion
      assert "MAGIC COMMENT" in out, "the containerd config does not contain the magic comment"
```
