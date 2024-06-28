From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cyclonedds-python: init at 0.10.5
Date: Fri, 28 Jun 2024 09:19:24 +0000
Message-ID: <322015.rc1658408862@nixpkgs.nixlore.dev>
In-Reply-To: <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
References: <322015@nixpkgs.nixlore.dev> <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322015#discussion_r1658408862
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclonedds-python/default.nix b/pkgs/development/python-modules/cyclonedds-python/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python binding for Eclipse Cyclone DDS";
> +    homepage = "https://github.com/eclipse-cyclonedds/cyclonedds-python";
> +    changelog = "https://github.com/eclipse-cyclonedds/cyclonedds-python/releases/tag/${version}";
> +    license = licenses.epl20;
> +    maintainers = with maintainers; [ kvik ];
> +  };

```suggestion
  meta = {
    description = "Python binding for Eclipse Cyclone DDS";
    homepage = "https://github.com/eclipse-cyclonedds/cyclonedds-python";
    changelog = "https://github.com/eclipse-cyclonedds/cyclonedds-python/releases/tag/${version}";
    license = lib.licenses.epl20;
    maintainers = with lib.maintainers; [ kvik ];
  };
```
please avoid `with lib` here, because it may cause a confusion. refer: https://github.com/NixOS/nixpkgs/issues/208242
