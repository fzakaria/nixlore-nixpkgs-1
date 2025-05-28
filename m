From: "Treeways" <Treeways@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spacedrive: Cannot pass setup screen
Date: Wed, 28 May 2025 09:47:09 +0000
Message-ID: <411693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411693
X-GitHub-Login: Treeways
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

In the initial setup screen, there are two bugs:

- The text in step 1 has a very odd layout, almost like a flexbox is being compressed.
- The `Create Library` button is completely disabled on step 2, blocking access to the app.
  - There is a tiny little radio button on this page; clicking on it has no effect.

### Steps to reproduce

1. Install and open Spacedrive.
2. Proceed with the initial setup.

### Expected behaviour

I should be able to pass the setup screen at the very minimum.

### Screenshots

<image src="https://github.com/user-attachments/assets/7e3141a9-82db-439a-9a1e-11768f4dc51b" height=500px />

<image src="https://github.com/user-attachments/assets/ce6d9409-8fe8-48d6-9062-dcceefe2a375" width=400px />

### Relevant log output
```console
> , spacedrive
  2025-05-28T09:31:46.196024Z  INFO sd_core: Starting core;, data_directory: /home/treeways/.local/share/spacedrive
    at core/src/lib.rs:93

  2025-05-28T09:31:46.196773Z  INFO sd_task_system::system: Task system online!, workers_count: 8
    at crates/task-system/src/system.rs:99

  2025-05-28T09:31:46.197596Z  INFO libp2p_swarm: local_peer_id: 12D3KooWGvPto8YCJXpdc8hggfXJjoPxKNKn4tzfhFj6Ej74fPWo
    at /home/runner/.cargo/git/checkouts/rust-libp2p-5bf6f5083e224a9a/1024411/swarm/src/lib.rs:372

  2025-05-28T09:31:46.197673Z  INFO sd_core::p2p::manager: Setting quic ipv4 listener;, ipv4_port: None
    at core/src/p2p/manager.rs:220

  2025-05-28T09:31:46.197687Z  INFO sd_core::p2p::manager: Setting quic ipv6 listener;, ipv6_port: None
    at core/src/p2p/manager.rs:243

  2025-05-28T09:31:46.197717Z  INFO sd_core::p2p::manager: Node is now online listening;, remote_identity: aY0+bAkqxf479udvhykQ3eqdPrsjnfcQcm1xKeWNIrg, peer_id: Libp2pPeerId(PeerId("12D3KooWGvPto8YCJXpdc8hggfXJjoPxKNKn4tzfhFj6Ej74fPWo")), addresses: [Listener { id: ListenerId(0), name: "libp2p-quic", addrs: {} }]
    at core/src/p2p/manager.rs:104

  2025-05-28T09:31:46.348792Z  WARN sd_core_cloud_services::client: Failed to initialize cloud services client; This is a best effort and we will continue in Not Connected mode, e: FailedToRequestApiAddress(Reqwest(reqwest::Error { kind: Request, url: "https://auth.spacedrive.com/cloud-api-address", source: hyper_util::client::legacy::Error(Connect, Ssl(Error { code: ErrorCode(1), cause: Some(Ssl(ErrorStack([Error { code: 167772294, library: "SSL routines", function: "tls_post_process_server_certificate", reason: "certificate verify failed", file: "ssl/statem/statem_clnt.c", line: 2091 }]))) }, X509VerifyResult { code: 18, error: "self-signed certificate" })) }))
    at core/crates/cloud-services/src/client.rs:102

  2025-05-28T09:31:46.349856Z  INFO sd_core::volume::actor: Volume manager actor started
    at core/src/volume/actor.rs:102

  2025-05-28T09:31:46.648736Z ERROR sd_core::volume::state: Failed to perform speed test for volume, e: Cancelled
    at core/src/volume/state.rs:117

  2025-05-28T09:31:46.648874Z  INFO sd_core::volume::actor: Volume manager actor initialized
    at core/src/volume/actor.rs:201

  2025-05-28T09:31:46.648984Z  WARN sd_core::volume::watcher: Failed to watch path /media: No such file or directory (os error 2)
    at core/src/volume/watcher.rs:121

  2025-05-28T09:31:46.649029Z  WARN sd_core::volume::watcher: Failed to watch path /run/media: No such file or directory (os error 2)
    at core/src/volume/watcher.rs:121

  2025-05-28T09:31:46.649322Z  INFO sd_core: Spacedrive online!
    at core/src/lib.rs:264

  2025-05-28T09:31:46.649483Z  INFO sd_desktop::tauri_plugins: Internal server listening on: http://127.0.0.1:38679
    at apps/desktop/src-tauri/src/tauri_plugins.rs:71

emitting event for Some(VolumeFingerprint([184, 231, 73, 236, 40, 49, 212, 165, 43, 152, 31, 5, 88, 218, 3, 205, 117, 182, 10, 135, 82, 72, 88, 6, 225, 156, 225, 242, 201, 65, 86, 183]))
emitting event for Some(VolumeFingerprint([76, 245, 31, 35, 101, 208, 81, 110, 88, 16, 248, 1, 170, 240, 91, 187, 157, 14, 214, 115, 248, 218, 250, 23, 18, 219, 12, 119, 98, 140, 19, 183]))
  2025-05-28T09:31:46.687680Z ERROR sd_core::volume::speed: Failed to remove test file: No such file or directory (os error 2)
    at core/src/volume/speed.rs:79
    in sd_core::volume::speed::speed_test with volume_name=/dev/nvme0n1p1

  2025-05-28T09:31:46.860124Z  INFO sd_core::p2p::manager: Updated p2p relay configuration successfully.
    at core/src/p2p/manager.rs:157

  2025-05-28T09:31:47.025382Z ERROR sd_core::api::keys: Failed to read file: "No such file or directory (os error 2)"
    at core/src/api/keys.rs:66

  2025-05-28T09:31:47.025401Z ERROR rspc::internal::jsonrpc_exec: Error executing query operation String("hjh7rdd4ws4"): ErrResolverError(Error { code: InternalServerError, message: "Failed to read file \"/home/treeways/.local/share/spacedrive/.sdks\"", cause: None })
    at /home/runner/.cargo/git/checkouts/rspc-264254b19e111e45/6a77167/src/internal/jsonrpc_exec.rs:224
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802491.7c43f080a7f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/d0gkkdlqbd27j94malk85bqi1qircfia-nixos-25.05/nixos`

### Notify maintainers

@DataHearth @heisfer @MikaelFangel @stepbrobd

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411693
