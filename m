From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crossplane-cli: init at 1.14.3
Date: Thu, 30 Nov 2023 00:06:07 +0000
Message-ID: <265354.c1832892315@nixpkgs.nixlore.dev>
In-Reply-To: <265354@nixpkgs.nixlore.dev>
References: <265354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265354#issuecomment-1832892315
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @selfuryon I don't think it's necessary to change the name of the binary too, as an example see [`kubernetes-helm`](https://github.com/NixOS/nixpkgs/blob/63074ef47177bb7304cba1c7deca987739af0383/pkgs/applications/networking/cluster/helm/default.nix) which still uses the binary name `helm`.

It's the problem of naming:
* Crossplane already has `crossplane` application: it's original crossplane controller in Kubernetes pod
* Crossplane internally called this cli utility as `crank`, but in all [manuals](https://docs.crossplane.io/latest/cli/) reference it like `crossplane` or `crossplane cli`. For example, their [installation script](https://raw.githubusercontent.com/crossplane/crossplane/master/install.sh) rename `crank` to `crossplane`
* nixpkgs already has `crossplane` app, so I needed to specify crossplane somehow, so I decided to name it `crossplane-cli`.

But how do you suggest to name it? `crossplane-crank`?
