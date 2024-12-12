From: "tombowditch" <tombowditch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prometheus 3.x remote_write enable_http2 option cannot be set
Date: Thu, 12 Dec 2024 10:21:17 +0000
Message-ID: <364538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364538
X-GitHub-Login: tombowditch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

In [prometheus 3.x migration guide](https://prometheus.io/docs/prometheus/latest/migration/#configuration), it mentions the following:
> The http_config.enable_http2 in remote_write items default has been changed to false. In Prometheus v2 the remote write http client would default to use http2. In order to parallelize multiple remote write queues across multiple sockets its preferable to not default to http2. If you prefer to use http2 for remote write you must now set http_config.enable_http2: true in your remote_write configuration section.

From what I can see, it is not possible to set `enable_http2` (under `remote_write`) back to `true`; thus breaking certain remoteWrite configurations on upgrade. You can set `configText` and do it there, but you'd have to put the entire config  into `configText` and not configure it in Nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364538
