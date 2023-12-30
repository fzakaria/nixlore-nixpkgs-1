From: "gebi" <gebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes-helm defaults to kubeVersion v1.20.0
Date: Sat, 30 Dec 2023 14:22:44 +0000
Message-ID: <277657.c1872537110@nixpkgs.nixlore.dev>
In-Reply-To: <277657@nixpkgs.nixlore.dev>
References: <277657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277657#issuecomment-1872537110
X-GitHub-Login: gebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edude03 normally helm takes the k8s version from the go k8s client lib and increments the first part by 1 to arrive at the k8s version.

https://github.com/helm/helm/blob/276121c8693b48978eae5c09602b1e74d9a2a7e6/Makefile#L62
```Makefile
# Define constants based on the client-go version
K8S_MODULES_VER=$(subst ., ,$(subst v,,$(shell go list -f '{{.Version}}' -m k8s.io/client-go)))
K8S_MODULES_MAJOR_VER=$(shell echo $$(($(firstword $(K8S_MODULES_VER)) + 1)))
K8S_MODULES_MINOR_VER=$(word 2,$(K8S_MODULES_VER))

LDFLAGS += -X helm.sh/helm/v3/pkg/lint/rules.k8sVersionMajor=$(K8S_MODULES_MAJOR_VER)
LDFLAGS += -X helm.sh/helm/v3/pkg/lint/rules.k8sVersionMinor=$(K8S_MODULES_MINOR_VER)
LDFLAGS += -X helm.sh/helm/v3/pkg/chartutil.k8sVersionMajor=$(K8S_MODULES_MAJOR_VER)
LDFLAGS += -X helm.sh/helm/v3/pkg/chartutil.k8sVersionMinor=$(K8S_MODULES_MINOR_VER)
```

On my current dev system the output is as following (debian sid)
```
K8S_MODULES_VER: 0 29 0
K8S_MODULES_MAJOR_VER 1
K8S_MODULES_MINOR_VER 29
```

In go you can directly set [those variables](https://github.com/helm/helm/blob/276121c8693b48978eae5c09602b1e74d9a2a7e6/pkg/chartutil/capabilities.go#L34) via `LDFLAGS` as the Makefile does, but it's not always clear that those things can just be overridden that easily.

i'd prepare a patch but i've no idea on how to add some script execution into `cluster/helm/default.nix` to fetch the variables :/
