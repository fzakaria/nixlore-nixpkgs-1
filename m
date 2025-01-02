From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cloudflared` build from source uses a custom `go` toolchain
Date: Thu, 02 Jan 2025 10:57:38 +0000
Message-ID: <370185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370185
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

See installation steps: https://github.com/cloudflare/cloudflared?tab=readme-ov-file#installing-cloudflared

I encountered this while creating tunnels using `services.cloudflared.tunnels`, the service was failing with `ERR Failed to serve quic connection error="context canceled" connIndex=0 event=0`.

Upon checking the issues in `cloudflared`, I came across the solution: https://github.com/cloudflare/cloudflared/issues/1158#issuecomment-1898600834

## Steps To Reproduce

Steps to reproduce the behavior:

1. Create cloudflared tunnels:
```
services.cloudflared = {
    enable = true;
    tunnels = {
      “<tunnel-name>" = {
        credentialsFile = <path-to-credentials-file>;
        ingress = {
          “<domain>" = {
            service = “<localhost-service-url>";
          };
        };
      };
    };
  };
```
2. Inspect the logs of the service with `journalctl`

## Expected behavior

Successful cloudflare tunnel creation

## Metadata
- system: `"aarch64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.11 (Vicuna), 24.11.20250101.b277525`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8f9nabkqi1mzgg16lcr4i8bqkxbsc6bw-source`

## Notify maintainers
@bbigras @ericnorris @thoughtpolice @piperswe @qjoly

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370185
