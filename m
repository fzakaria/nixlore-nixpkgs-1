From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Sat, 09 Nov 2024 07:14:53 +0000
Message-ID: <354513.c2466090848@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-2466090848
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Frontear Can you please not tell people how they should or should not use NixOS? 
Not everyone has "Nix packaging" in it's pure form as a hobby and sometimes just need to get work done and get on with their live. I noticed the same line communication also in other places. nix-ld is an optional module and you don't have to use it if you don't like.

@tobiasBora I cannot think of an easy to way to inject all runtime libraries into your system closure. Nix only knows about system dependencies but runtime dependencies are figured out during the build. And as @SuperSandro2000 noted, we will likely have libraries in different versions in our NixOS closure that will be not compatible with each other. So an automatic approach that just pulls in all libraries will likely not work. i.e. if someone mixes nixpkgs unstable and stable they can end up will crash very likely. 

However there might be ways to analyze binaries with tools like `lddtree` and feed the input into `nix-index` to generate a better list. Since `nix-index` will likely report multiple hits for a package, I would use some sort of page rank algorithm to prefer packages that have more dependent packages. However this tool would be something that would generate the code rather to be imported in your NixOS configuration than a magic NixOS option, hence nixpkgs might be not the best place to start with it.
