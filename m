From: "ejiek" <ejiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pulumi-resource-aws v6.28.1 (unstable)
Date: Wed, 03 Apr 2024 10:51:08 +0000
Message-ID: <300994.c2034237348@nixpkgs.nixlore.dev>
In-Reply-To: <300994@nixpkgs.nixlore.dev>
References: <300994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300994#issuecomment-2034237348
X-GitHub-Login: ejiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've test from different locations and got both:
```
1b98riamsayir5ram7l1gh4yd7hjf8jid9h6rb4bnw9mcw9fc5x7
```
and
```
1ysm8sgjx74xlmsnbi8ygvncjy0vlqi8mj7z5h1pcpxln9xd5jv1
```

While archives are different, files inside are identical:
```
61cbd27ab2b45f76032cffc88a22a61b78c9ec7e1ec56575a59d9c2e9f4655fb  1y/5cvlrp9435p04ml8nqxzb3h2pn1vpfnr-pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz
26f1c56113856e3ffa785ba3600fa53b6cde57d89f62e97db96c49408fe66845  1y/CHANGELOG_OLD.md
cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  1y/LICENSE
da8953d965a1b2bb916513833e4ae8a0076617b00e33c5ce42150a97b0d3c544  1y/pulumi-resource-aws
0f5c4bdfa8dc89d42880cd4ea78b3398d17651c3e21d2ec5a3fdd3a7c8ac5904  1y/README.md
```

```
a717e612673571bbc8ca06a6162572129ee6097c819eaa72c9d12b5d55cc28ad  1b/b9j1adam9ym2cmqixygnk4f6fb17cg9j-pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz
26f1c56113856e3ffa785ba3600fa53b6cde57d89f62e97db96c49408fe66845  1b/CHANGELOG_OLD.md
cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  1b/LICENSE
da8953d965a1b2bb916513833e4ae8a0076617b00e33c5ce42150a97b0d3c544  1b/pulumi-resource-aws
0f5c4bdfa8dc89d42880cd4ea78b3398d17651c3e21d2ec5a3fdd3a7c8ac5904  1b/README.md
```

It seems that archives where created in a different manner. Here's `file` output for each:
```
1y/5cvlrp9435p04ml8nqxzb3h2pn1vpfnr-pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz: gzip compressed data, max compression, original size modulo 2^32 678070784 gzip compressed data, reserved method, ASCII, has CRC, extra field, from FAT filesystem (MS-DOS, OS/2, NT), original size modulo 2^32 678070784
```

```
1b/b9j1adam9ym2cmqixygnk4f6fb17cg9j-pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz: gzip compressed data, max compression, original size modulo 2^32 678070784 gzip compressed data, reserved method, ASCII, has CRC, extra field, has comment, encrypted, from FAT filesystem (MS-DOS, OS/2, NT), original size modulo 2^32 678070784
```

`1b` has fields `has comment, encrypted` that `1y` doesn't. I haven't figured out how to view this difference. My assumption is that it's some CDN thing with compression settings being different for different ~~endpoints~~ locations.
