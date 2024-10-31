From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Convert elm-review from node2nix to buildNpmPackage
Date: Thu, 31 Oct 2024 08:21:41 +0000
Message-ID: <351767.c2449295294@nixpkgs.nixlore.dev>
In-Reply-To: <351767@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767#issuecomment-2449295294
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zupo  I validated the ca-cache. It seems not all packages are installed. Maybe due to missing integrity hashes as mentioned. (Didn't dive into the rust code there.)

Workaround without vendoring in my mind: Create a fixed output derivation for node_modules?

You could try to install dependencies with npm natively and pass the generated node_modules to your package. 
Trusting npm itself to be reproducible and properly lock the dependencies.
You can then pass this as `npmDeps`. Since you dont need any other logic you can disable build and configure phases and copy the node_modules manually (maybe symlinking would also work?)

But this might be potentially unstable? But could also be fine. There are cases where the registry randomly gives u other reponses, in which case both methods should fail.

Both solutions have pro and cons so it might be up for the node ecosystem maintainers to decide what they prefer.
I guess @dotlambda already pointed that he would prefer a vendored lockfile.
