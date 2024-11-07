From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yaml timestamp strings are no longer quoted
Date: Thu, 07 Nov 2024 23:22:03 +0000
Message-ID: <354336.c2463417519@nixpkgs.nixlore.dev>
In-Reply-To: <354336@nixpkgs.nixlore.dev>
References: <354336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354336#issuecomment-2463417519
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changed the YAML implementation from PyYAML to ruamel-yaml, and that caused other fixtures of ours to complain. But neither ours nor their fixtures noticed this.

The yaml formatter in nixpkgs works by calling `json2yaml` on the JSON output of the given object. Ideally we can create a small reproducer for upstream, so that they can adjust the YAML output to resolve this.
