From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next-{desktop,server}: init at 0.90.12
Date: Tue, 31 Dec 2024 21:21:23 +0000
Message-ID: <356930.c2566715808@nixpkgs.nixlore.dev>
In-Reply-To: <356930@nixpkgs.nixlore.dev>
References: <356930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356930#issuecomment-2566715808
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was working up to a few days ago where electron_31 failed to build. I'm getting these errors

```
warning: Git tree '/Storage/TechNet' is dirty
building the system configuration...
warning: Git tree '/Storage/TechNet' is dirty
error: builder for '/nix/store/3xmv4rw48h2dfl4ij77dmqjzhiq4rli4-electron-unwrapped-31.7.6.drv' failed with exit code 1;
       last 25 log lines:
       >       |                    ^
       > ../../third_party/perfetto/include/perfetto/tracing/internal/track_event_data_source.h:337:20: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
       >   337 |     Base::template CallIfEnabled(
       >       |                    ^
       > ../../third_party/perfetto/include/perfetto/tracing/internal/track_event_data_source.h:352:20: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
       >   352 |     Base::template Trace([&](typename Base::TraceContext ctx) {
       >       |                    ^
       > ../../third_party/perfetto/include/perfetto/tracing/internal/track_event_data_source.h:499:20: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
       >   499 |     Base::template Trace([&](typename Base::TraceContext ctx) {
       >       |                    ^
       > ../../third_party/perfetto/include/perfetto/tracing/internal/track_event_data_source.h:1050:22: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
       >  1050 |       Base::template TraceWithInstances(instances, std::move(lambda));
       >       |                      ^
       > ../../third_party/perfetto/include/perfetto/tracing/internal/track_event_data_source.h:1064:20: error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]
       >  1064 |     Base::template Trace([&](typename Base::TraceContext ctx) {
       >       |                    ^
       > 6 errors generated.
       > [2641/50420] CXX obj/third_party/perfetto/src/tracing/client_api_without_backends/track_event_state_tracker.o
       > [2642/50420] CXX obj/third_party/perfetto/src/trace_processor/importers/proto/minimal/track_event_tracker.o
       > [2643/50420] CXX obj/third_party/perfetto/src/tracing/client_api_without_backends/tracing.o
       > [2644/50420] CXX obj/third_party/perfetto/src/trace_processor/importers/proto/minimal/track_event_parser.o
       > [2645/50420] CXX obj/third_party/perfetto/src/tracing/ipc/producer/producer/producer_ipc_client_impl.o
       > [2646/50420] CXX obj/third_party/perfetto/src/tracing/ipc/consumer/consumer/consumer_ipc_client_impl.o
       > [2647/50420] CXX obj/third_party/perfetto/src/tracing/client_api_without_backends/tracing_muxer_impl.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/3xmv4rw48h2dfl4ij77dmqjzhiq4rli4-electron-unwrapped-31.7.6.drv'.
error: 1 dependencies of derivation '/nix/store/gdv223k0cfmci49q0pp722wg8fpxra7s-electron-31.7.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nb88gsiq91vqgi947sw5sg03vg2ras1n-trilium-next-desktop-0.91.2-beta.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c6sp2ryjlpbdwh42hkhn8rn0wzr9gx7d-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wdbkn10s585ppfd6dx31429ngdylsa3x-nixos-system-Odin-25.05.20241229.88195a9.drv' failed to build

[beatlink@Odin:/Storage/TechNet]$ upgrade
```
