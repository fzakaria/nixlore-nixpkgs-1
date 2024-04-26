From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Fri, 26 Apr 2024 05:54:21 +0000
Message-ID: <276695.c2078681999@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#issuecomment-2078681999
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not seeing azure-devops in the extensions - some poking around suggests that's because `query-extension-index.sh` was run with the `--cli-version` flag below `2.30.0`. `az --version` reports 2.58.0 on nixos-unstable (which is how I've found to currently access these changes), Was this done intentionally? Am I just missing something obvious?
> 
> I'm attempting to use universal package artifacts in devops, and this PR was very promising until I realized the devops extension is missing.

Hey @JGerardoHarlan, the reason `azure-devops` isn't package yet is not due to the version used during generation but the extension requiring external dependencies:

```json
{
  "pname": "azure-devops",
  "description": "Tools for managing Azure DevOps.",
  "version": "1.0.0",
  "url": "https://github.com/Azure/azure-devops-cli-extension/releases/download/20240206.1/azure_devops-1.0.0-py2.py3-none-any.whl",
  "sha256": "658a2854d8c80f874f9382d421fa45abf6a38d00334737dda006f8dec64cf70a",
  "license": "MIT",
  "requires": [
    "distro (==1.3.0)",
    "distro==1.3.0"
  ]
}
```
This PR only packages dependencies that have no dependencies and thus can be packaged automatically.

I'll try to find the time this weekend to package the extension as an example for how extensions with external dependencies can be added.
