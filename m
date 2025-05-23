From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php83Extensions.datadog_trace: latest version 1.9.0 doesn't build
Date: Fri, 23 May 2025 12:59:22 +0000
Message-ID: <410153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410153
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Updating to latest version result on a build error and so we cannot have php84 support on this php module

### Steps to reproduce

```
nix-shell maintainers/scripts/update.nix --argstr package php83Extensions.datadog_trace
nix-build . -A php83Extensions.datadog_trace --argstr system x86_64-linux
```

### Expected behaviour

Be able to have the latest upstream version to build

### Screenshots

_No response_

### Relevant log output

```console
*** Warning: Linking the shared library ddtrace.la against the
*** static library /build/source/target/tracer-release/libddtrace_php.a is not portable!
echo "{ global:" > .libs/ddtrace.ver
 cat /build/source/ddtrace.sym | sed -e "s/\(.*\)/\1;/" >> .libs/ddtrace.ver
 echo "local: *; };" >> .libs/ddtrace.ver
 gcc -shared  components/container_id/.libs/container_id.o components/log/.libs/log.o components/sapi/.libs/sapi.o components/string_view/.libs/string_view.o zend_abstract_interface/interceptor/php8/.libs/interceptor.o zend_abstract_interface/interceptor/php8/.libs/resolver.o zend_abstract_interface/jit_utils/.libs/jit_blacklist.o zend_abstract_interface/sandbox/php8/.libs/sandbox.o zend_abstract_interface/config/.libs/config.o zend_abstract_interface/config/.libs/config_decode.o zend_abstract_interface/config/.libs/config_ini.o zend_abstract_interface/config/.libs/config_stable_file.o zend_abstract_interface/config/.libs/config_runtime.o zend_abstract_interface/env/.libs/env.o zend_abstract_interface/exceptions/.libs/exceptions.o zend_abstract_interface/headers/.libs/headers.o zend_abstract_interface/hook/.libs/hook.o zend_abstract_interface/json/.libs/json.o zend_abstract_interface/symbols/.libs/lookup.o zend_abstract_interface/symbols/.libs/call.o zend_abstract_interface/uri_normalization/.libs/uri_normalization.o zend_abstract_interface/zai_string/.libs/string.o ext/vendor/mpack/.libs/mpack.o ext/vendor/mt19937/.libs/mt19937-64.o src/dogstatsd/.libs/client.o ext/.libs/handlers_curl.o ext/hook/.libs/uhook_attributes.o ext/hook/.libs/uhook_otel.o ext/.libs/handlers_fiber.o ext/.libs/ddtrace.o ext/.libs/agent_info.o ext/.libs/asm_event.o ext/.libs/arrays.o ext/.libs/auto_flush.o ext/.libs/autoload_php_files.o ext/.libs/collect_backtrace.o ext/.libs/comms_php.o ext/.libs/compat_string.o ext/.libs/coms.o ext/.libs/configuration.o ext/.libs/ddshared.o ext/.libs/distributed_tracing_headers.o ext/.libs/dogstatsd.o ext/.libs/dogstatsd_client.o ext/.libs/engine_api.o ext/.libs/engine_hooks.o ext/.libs/exception_serialize.o ext/.libs/excluded_modules.o ext/.libs/git.o ext/.libs/handlers_api.o ext/.libs/handlers_exception.o ext/.libs/handlers_internal.o ext/.libs/handlers_kafka.o ext/.libs/handlers_pcntl.o ext/.libs/handlers_signal.o ext/.libs/inferred_proxy_headers.o ext/integrations/.libs/exec_integration.o ext/integrations/.libs/integrations.o ext/.libs/ip_extraction.o ext/.libs/standalone_limiter.o ext/.libs/live_debugger.o ext/.libs/logging.o ext/limiter/.libs/limiter.o ext/.libs/memory_limit.o ext/.libs/otel_config.o ext/priority_sampling/.libs/priority_sampling.o ext/.libs/profiling.o ext/.libs/random.o ext/.libs/remote_config.o ext/.libs/serializer.o ext/.libs/sidecar.o ext/.libs/signals.o ext/.libs/span.o ext/.libs/startup_logging.o ext/.libs/telemetry.o ext/.libs/threads.o ext/.libs/trace_source.o ext/tracer_tag_propagation/.libs/tracer_tag_propagation.o ext/.libs/user_request.o ext/hook/.libs/uhook.o ext/hook/.libs/uhook_legacy.o //build/source/components-rs/.libs/mock_php.o  -lcurl -lm /build/source/target/tracer-release/libddtrace_php.a -lrt  -pthread -Wl,--undefined-version -Wl,-soname -Wl,ddtrace.so -Wl,-version-script -Wl,.libs/ddtrace.ver -o .libs/ddtrace.so
impure path `//build/source/components-rs/.libs/mock_php.o' used in link
collect2: error: ld returned 1 exit status
make: *** [Makefile:473: ddtrace.la] Error 1
error: Cannot build '/nix/store/2x3xjdwi03jzsva5mszx9sp193ccfkcf-php-ddtrace-1.9.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/yr58izqdg9014qq8pqpiw5zdzqz83cr9-php-ddtrace-1.9.0


Feels like we have a double / in the path `//build/source/components-rs/.libs/mock_php.o` not sure if the issue comes from rust tooling or cmake.
```

### Additional context

should allow use to revert https://github.com/NixOS/nixpkgs/pull/375109/commits/22ee62f58d745154964bd47bb0cf395584a78c54

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-34-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.0`
 - nixpkgs: `/nix/store/m3s9kr28wjhh52qkjrd9spnd4l6lprwf-nixpkgs/nixpkgs`

### Notify maintainers


cc @NixOS/php 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/410153
