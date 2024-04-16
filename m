From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: document upkeep process
Date: Tue, 16 Apr 2024 15:18:43 +0000
Message-ID: <298479.c2059346742@nixpkgs.nixlore.dev>
In-Reply-To: <298479@nixpkgs.nixlore.dev>
References: <298479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298479#issuecomment-2059346742
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  it does force people on unstable to upgrade more aggressively.

To avoid coupling system upgrade and K3s upgrade, it would be necessary to keep last stable version in unstable. This would avoid breaking K3s instantly on system upgrades, and the user could migrate K3s version at his own timing, in a discrete manner. As Kubernetes has differences in application, such as manifests version, CRDs, adds-ons having to catch up to Kubernetes version. This makes sense. So, I agree, that last proposal was too aggressive to unstable (could affect applications not ready for lastest version) and stable (coupled system upgrade). The proposal of a hasty upgrade was in trying to comply with previous nixpkgs release manager demands.

So the compromise of the compromise, would be to keep at least one/the last version of stable in unstable. Then, stable users can upgrade NixOS without going into an instant K3s upgrade crisis.

Thoughts?
