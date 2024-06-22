From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: fix service reload to restart
Date: Sat, 22 Jun 2024 11:26:26 +0000
Message-ID: <321673.r2133719796@nixpkgs.nixlore.dev>
In-Reply-To: <321673@nixpkgs.nixlore.dev>
References: <321673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321673#pullrequestreview-2133719796
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You are right. It's a problem that you can't signal to these components that they need to reload their certificates, and tbh I think that should be fixed upstream. However; just restarting causes disruption to running clusters. Without coordination, the k8s api becomes momentarily unavailable - so this is a somewhat breaking change, imo.

You _could_ implement a signal interceptor at the apiserver and controllermanager service and restart the service when it receives SIGHUP, if that's what you really want in your setup?

That said; I guess I'm kinda ok with this change, since the easyCerts module was never designed to support HA control-planes. But I would like at least a rel note on it, so that noone gets a grim surprise.

One day, someone else might design a true HA NixOS-Kubernetes-module. :)
