From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error flushing series: dropping series payload:
Date: Thu, 30 Nov 2023 12:54:31 +0000
Message-ID: <271181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271181
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've got a bunch of errors and datadog support gives up because `nixos` is not supported (come on, you are super expensive and can't check out 2 lines of code, it's not like packaging a program fully changes its functioning...).
Basically the hosts dont report anything to datadog:
```
aggregator/aggregator.go:497 in updateSerieTelemetry) | Error flushing series: dropping series payload: not implemented
aggregator/aggregator.go:497 in updateSerieTelemetry) | Error flushing series: dropping series payload: not implemented
serializer/serializer.go:410 in sendMetadata) | Sent metadata payload, size (raw/compressed): 1069/1069 bytes.
aggregator/aggregator.go:497 in updateSerieTelemetry) | Error flushing series: dropping series payload: not implemented
aggregator/aggregator.go:497 in updateSerieTelemetry) | Error flushing series: dropping series payload: not implemented
aggregator/aggregator.go:497 in updateSerieTelemetry) | Error flushing series: dropping series payload: not implemented
```
I am using unstable so datadog-agent https://github.com/NixOS/nixpkgs/pull/268064 with the module.

If I have to fix bugs in the datadog client, I prefer to switch to a cheaper opensource alternative like https://github.com/hyperdxio/hyperdx.
so just posting this in case someone has an idea. Else bye bye datadog.

### Notify maintainers

cc @thoughtpolice @domenkozar @rvl @viraptor

### Metadata

nixos-unstable, with this version of datadog https://github.com/NixOS/nixpkgs/pull/268064

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271181
