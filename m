From: "TheSunCat" <TheSunCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Containers/toolbox seems broken
Date: Fri, 14 Mar 2025 12:03:45 +0000
Message-ID: <324804.c2724483085@nixpkgs.nixlore.dev>
In-Reply-To: <324804@nixpkgs.nixlore.dev>
References: <324804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324804#issuecomment-2724483085
X-GitHub-Login: TheSunCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had this start happening to me, despite not having changed anything in my setup (besides updating). I found the issue thru distrobox failing:
```cpp
mat@nyx ~> distrobox enter arch                                                                                                                                        
Error: no such container arch
WARN[0000] Found incomplete layer "571860272d81ff87111ae0a2799169ce7f98d1711d31db3cce810dad6660f45f", deleting it 
WARN[0000] Unexpected error on reading Additional Layer Store pointer open /home/mat/.local/share/containers/storage/overlay/571860272d81ff87111ae0a2799169ce7f98d1711d31db3cce810dad6660f45f/additionallayer: permission denied
Create it now, out of image registry.fedoraproject.org/fedora-toolbox:latest? [Y/n]: n
Ok. For creating it, run this command:
	distrobox create <name-of-container> --image <remote>/<docker>:<tag>
```
The same happens with `podman rm arch` and `docker rm arch`. The directory it's talking about is owned by `Uid: (100000/ UNKNOWN)   Gid: (100000/ UNKNOWN)`, which is strange. My user's groups are `users wheel dialout networkmanager libvirtd input adbusers`
