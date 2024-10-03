From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 400 error when immich client interacts with immich server.
Date: Thu, 03 Oct 2024 23:35:43 +0000
Message-ID: <346275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346275
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This might be the wrong place to submit the report but before annoying upstream immich, I thought I would ask if I had missed some immich shenaningan.

(First of all thanks to the people who made nixpkgs+immich possible. immich looks very polished and it might made possible for me to close the google photo account.).

I am running nixos-unstable with  https://github.com/NixOS/nixpkgs/pull/345126 (not sure why, it seemed harmless to cherry-pick).

I have installed immich behind a cname and an nginx with virtualhost immich.mydomain.com and https enabled.
I've got    `machine-learning = { enable = false; };` sadly because it wont build with cuda enabled (for 1.115 at least).

I can upload pictures via the UI just fine. But when I use the CLI I get:
```
$ immich --version
2.2.22
$ immich upload ~/Photos/toto.jpg
Crawling for assets...
Checking files | ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░ | 0% | ETA: 0s | 0/1 assets
Found 0 new files and 0 duplicates
Failed to verify 1 file:
- /home/teto/Photos/toto.jpg - Error: Error: 400
All assets were already uploaded, nothing to do.
```
and on the server's journalctl:
```
`HttpException(400): {"message":["id must be a UUID"],"error":"Bad Request","statusCode":400}`
```
Sounds to me like mismatched CLI and server versions but both are the latest ? Could not find an answer in upstream tracker.
`
ExecStart=/nix/store/1v2r4l57p8qmsy8nk10gx558s6d2aj2p-immich-1.116.2/bin/server
`
(had the same error with 1.115).
On the bottom left, I have this picture that is weird since I can upload from website and it seems to operate fine.
![image](https://github.com/user-attachments/assets/2f6a1d45-ac91-47b2-b400-fc4237869dd8)

I can report this upstream after insight from people more familiar with immich on nixpkgs.

### Expected behavior

1. I can upload pictures from CLI
2. I have  "Server online" displayed instead of "server offline"

### Notify maintainers

@Scrumplex

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346275
