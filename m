From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: fix darwin binary symlink
Date: Mon, 13 Jan 2025 00:30:42 +0000
Message-ID: <373271.c2585991310@nixpkgs.nixlore.dev>
In-Reply-To: <373271@nixpkgs.nixlore.dev>
References: <373271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373271#issuecomment-2585991310
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This indeed fixed the symlink but for some reason it segfaults when I try to start the app
```console
$ /nix/store/32qb3p94j2v4p8ylbg152ij9h4n53vmx-spacedrive-0.4.2/Applications/Spacedrive.app/Contents/MacOS/sd-desktop
  2025-01-13T00:28:10.176539Z  INFO sd_core: Starting core;, data_directory: /Users/ysun/Library/Application Support/spacedrive
    at core/src/lib.rs:100

  2025-01-13T00:28:10.176874Z  INFO sd_task_system::system: Task system online!, workers_count: 6
    at crates/task-system/src/system.rs:99

  2025-01-13T00:28:10.177273Z  INFO libp2p_swarm: local_peer_id: 12D3KooWLYjctMzrnS3qesUHwQLKKGnqNSuw7VrZ7wqEDVbwVrZK
    at /Users/runner/.cargo/git/checkouts/rust-libp2p-5bf6f5083e224a9a/a005656/swarm/src/lib.rs:368

  2025-01-13T00:28:10.268660Z  INFO sd_core::p2p::manager: Setting quic ipv4 listener;, ipv4_port: None
    at core/src/p2p/manager.rs:219

  2025-01-13T00:28:10.268678Z  INFO sd_core::p2p::manager: Setting quic ipv6 listener;, ipv6_port: None
    at core/src/p2p/manager.rs:242

  2025-01-13T00:28:10.268694Z  INFO sd_core::p2p::manager: Node is now online listening;, remote_identity: n2+EhPx3TJXMmiXAMLsXufW0E8iKZeQzd1WXRlop6jY, peer_id: Libp2pPeerId(PeerId("12D3KooWLYjctMzrnS3qesUHwQLKKGnqNSuw7VrZ7wqEDVbwVrZK")), addresses: [Listener { id: ListenerId(0), name: "libp2p-quic", addrs: {} }]
    at core/src/p2p/manager.rs:104

  2025-01-13T00:28:10.271173Z  INFO quaint::pooled: Starting a sqlite pool with 1 connections.
    at /Users/runner/.cargo/git/checkouts/prisma-engines-8e1416dd0e571d11/7585285/quaint/src/pooled.rs:342
    in sd_core::library::manager::load with library_id=22521e01-ba5f-4c10-950b-379ad60f9685 db_path=/Users/ysun/Library/Application Support/spacedrive/libraries/22521e01-ba5f-4c10-950b-379ad60f9685.db config_path=/Users/ysun/Library/Application Support/spacedrive/libraries/22521e01-ba5f-4c10-950b-379ad60f9685.sdlibrary should_seed=true

  2025-01-13T00:28:10.276885Z  INFO schema_core::commands::apply_migrations: Analysis run in 0ms, analysis_duration_ms: 0
    at /Users/runner/.cargo/git/checkouts/prisma-engines-8e1416dd0e571d11/7585285/schema-engine/core/src/commands/apply_migrations.rs:44

  2025-01-13T00:28:10.417979Z  INFO sd_core::location::manager::watcher: Location watcher gracefully shutdown
    at core/src/location/manager/watcher/mod.rs:170
    in sd_core::location::manager::watcher::location_watcher with location_id=1 library_id=22521e01-ba5f-4c10-950b-379ad60f9685 location_path=Some("/Users/ysun/Movies")

  2025-01-13T00:28:10.418328Z  INFO sd_core::location::manager::watcher: Location watcher gracefully shutdown
    at core/src/location/manager/watcher/mod.rs:170
    in sd_core::location::manager::watcher::location_watcher with location_id=2 library_id=22521e01-ba5f-4c10-950b-379ad60f9685 location_path=Some("/Users/ysun/Pictures")

  2025-01-13T00:28:10.418704Z  INFO sd_core::location::manager::watcher: Location watcher gracefully shutdown
    at core/src/location/manager/watcher/mod.rs:170
    in sd_core::location::manager::watcher::location_watcher with location_id=3 library_id=22521e01-ba5f-4c10-950b-379ad60f9685 location_path=Some("/Users/ysun/Music")

  2025-01-13T00:28:10.419002Z  INFO sd_core::location::manager::watcher: Location watcher gracefully shutdown
    at core/src/location/manager/watcher/mod.rs:170
    in sd_core::location::manager::watcher::location_watcher with location_id=4 library_id=22521e01-ba5f-4c10-950b-379ad60f9685 location_path=Some("/Users/ysun/Downloads")

  2025-01-13T00:28:10.419286Z  INFO sd_core::location::manager::watcher: Location watcher gracefully shutdown
    at core/src/location/manager/watcher/mod.rs:170
    in sd_core::location::manager::watcher::location_watcher with location_id=5 library_id=22521e01-ba5f-4c10-950b-379ad60f9685 location_path=Some("/Users/ysun/Desktop")

  2025-01-13T00:28:10.419670Z  INFO sd_core::location::manager::watcher: Location watcher gracefully shutdown
    at core/src/location/manager/watcher/mod.rs:170
    in sd_core::location::manager::watcher::location_watcher with location_id=6 library_id=22521e01-ba5f-4c10-950b-379ad60f9685 location_path=Some("/Users/ysun/Documents")

  2025-01-13T00:28:10.419984Z  INFO sd_core: Spacedrive online!
    at core/src/lib.rs:225

  2025-01-13T00:28:10.420080Z  INFO sd_desktop::tauri_plugins: Internal server listening on: http://127.0.0.1:51446 http://127.0.0.1:51447 http://127.0.0.1:51448 http://127.0.0.1:51449
    at apps/desktop/src-tauri/src/tauri_plugins.rs:81

Error: nu::shell::terminated_by_signal

  × External command was terminated by a signal
   ╭─[entry #2:1:1]
 1 │ /nix/store/32qb3p94j2v4p8ylbg152ij9h4n53vmx-spacedrive-0.4.2/Applications/Spacedrive.app/Contents/MacOS/sd-desktop > ~/Downloads/a.log
   · ─────────────────────────────────────────────────────────┬────────────────────────────────────────────────────────
   ·                                                          ╰── terminated by SIGSEGV (11)
   ╰────
```
