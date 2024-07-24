From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rendering crashing in kdenlive (again)
Date: Wed, 24 Jul 2024 22:30:35 +0000
Message-ID: <329747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329747
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Rendering a project in Kdenlive with default rendering settings leads to the following error:

```
[libprotobuf ERROR /build/source/src/google/protobuf/descriptor_database.cc:642] File already exists in database: opencv-caffe.proto
[libprotobuf FATAL /build/source/src/google/protobuf/descriptor.cc:1986] CHECK failed: GeneratedDatabase()->Add(encoded_file_descriptor, size):
terminate called after throwing an instance of 'google::protobuf::FatalException'
what(): CHECK failed: GeneratedDatabase()->Add(encoded_file_descriptor, size):
```

### Steps To Reproduce

Steps to reproduce the behavior:

1. ```
    nix run github:nixos/nixpkgs/68c9ed8bbed9dfce253cc91560bf9043297ef2fe#kdePackages.kdenlive
    ```
    (`68c9ed8b...` is the latest revision of `nixpkgs/nixos-unstable` at the moment of writing this)

2. Add any clip to the timeline (for example, drag in an image)

3. Click "Render..." > "Render to File"

You might need to use `plasma5` as your desktop manager to reproduce this issue. There is [a discourse thread](https://discourse.nixos.org/t/rendering-crashing-in-kdenlive-in-24-05/46391) claiming that this crash doesn't happen on Plasma 6. I am using Plasma 5, but I am currently unable to verify if Plasma 6 would fix this issue (Plasma 6 is broken for me for unrelated reasons).

### Expected behavior

Render should succeed.

### Additional context

See issue #293315 for the previous instance of this problem.

### Notify maintainers

@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329747
