From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DRAFT: mesa: 24.0.5 -> 24.1.0-rc1
Date: Thu, 25 Apr 2024 09:39:13 +0000
Message-ID: <306738.c2076777378@nixpkgs.nixlore.dev>
In-Reply-To: <306738@nixpkgs.nixlore.dev>
References: <306738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306738#issuecomment-2076777378
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from mesa's `meson.build`:
```
with_intel_vk_rt = get_option('intel-rt') \
  .disable_auto_if(not with_intel_vk) \
  .disable_if(host_machine.cpu_family() != 'x86_64', error_message : 'Intel Ray Tracing is only supported on x86_64') \
  .allowed()
```
