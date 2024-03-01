From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Fri, 01 Mar 2024 18:00:47 +0000
Message-ID: <290808.c1973644262@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1973644262
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `xattr` is a [mac specific CLI tool](https://ss64.com/mac/xattr.html) and it is not available at the PATH during build time.
What's the nix recommended course of action?

```
❯ nix-shell -A corretto17 --pure

[nix-shell:~/src/github.com/NixOS/nixpkgs]$ which xattr
which: no xattr in (/nix/store/8rxm4jzw1dddm53rpc2zdqgafadn7d5n-bash-interactive-5.2-p21/bin:/nix/store/sp2zc9qkdc3y8289y04121qysndhwpax-unzip-6.0/bin:/nix/store/cj4knn6zm57bgxqm7xyspyyf65inzq43-zulu-ca-jdk-17.0.10/bin:/nix/store/0njllzg3kn3s552wy7blnvhxkyb3l0ja-gradle-7.6.3/bin:/nix/store/dsqzqql434x72yla2r9ym8m3s2zhzwvr-rsync-3.2.7/bin:/nix/store/qpd69yfix5psmsbv251ky18mc1lxnx70-coreutils-9.4/bin:/nix/store/bh3dlarp8jl8lgx4c6jzq10rxmcqdds2-zip-3.0/bin:/nix/store/fxx9fci30k4jwn60nk686q9zazgrk9s0-autoconf-2.72/bin:/nix/store/x6i5r0kvqrg848nicpwbzyih70brxj69-which-2.21/bin:/nix/store/ds256fb8aqfh3wpy9kzfhszlf6hd8ajc-xcodebuild-0.1.2-pre/bin:/nix/store/vma6hzcw19fbpfjll4yk33k52pw5wn0x-Toolchains/XcodeDefault.xctoolchain/bin:/nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin:/nix/store/3ijvz3w7ka2wfl3yk77r9c79c0fzb9j9-clang-16.0.6/bin:/nix/store/cwkgbzhwdkjp4sff8m3hbqisd7z333cn-cctools-binutils-darwin-wrapper-16.0.6-973.0.1/bin:/nix/store/79fqcmdsj5prcn7xcmfaj6i0qcrz9s13-cctools-binutils-darwin-16.0.6-973.0.1/bin:/nix/store/qpd69yfix5psmsbv251ky18mc1lxnx70-coreutils-9.4/bin:/nix/store/lb9k8p8c8bf8b5v4gayzyx656a8n9cbp-findutils-4.9.0/bin:/nix/store/ri18k5b34qlapg1908afz4z51z1b3fbl-diffutils-3.10/bin:/nix/store/g44k88l2xg41bgsdhsw609smypmiz6j7-gnused-4.9/bin:/nix/store/av92p4b35n68p837dqq6jq6gjdk6s19q-gnugrep-3.11/bin:/nix/store/spskfl77py9hyvh3f9sjsqcrbsaiprh0-gawk-5.2.2/bin:/nix/store/ivklia9w69144iys517bvbc0d8paj2ai-gnutar-1.35/bin:/nix/store/m7bk558n8sli5z52splzgvrih5gasbvc-gzip-1.13/bin:/nix/store/d6ki959pnsa3w8iydkfjcjrggyplk66i-bzip2-1.0.8-bin/bin:/nix/store/mfygsgqn2jnm14918y96rb7c9avvnpk0-gnumake-4.4.1/bin:/nix/store/0j90xxj4in0yk2dp7mpvsm8jqd9mrbs3-bash-5.2p26/bin:/nix/store/1s37mqrr4szz2r3fk4hm9rzzgk36jyk6-patch-2.7.6/bin:/nix/store/v4l2p3sm90qyfsfs7kyw1xb629f93z53-xz-5.4.6-bin/bin:/nix/store/69pprys9925xm0byrcb3b3nk73a7lszw-file-5.45/bin)
```
