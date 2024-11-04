From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: apple-sdk migration
Date: Mon, 04 Nov 2024 15:45:54 +0000
Message-ID: <353078.c2455059477@nixpkgs.nixlore.dev>
In-Reply-To: <353078@nixpkgs.nixlore.dev>
References: <353078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353078#issuecomment-2455059477
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize for the lack of clarity. I’m working on a documentation update for the new SDK, and I’ll add this situation. The recommended pattern is to add the SDK to your `buildInputs`. It is not necessary or recommended to override the one in the `stdenv`.

Unlike the old SDK pattern, there’s no risk from having multiple SDKs in your inputs. In fact, the SDK is designed with that situation in mind (because it turns out that it’s impossible to avoid in the general case). If there are multiple ones (from the `stdenv`, propagation, your inputs, etc), the highest version is chosen. The SDK uses a hook to do that.

https://github.com/NixOS/nixpkgs/blob/a86d06940e17a4c236d9ea3cefdd323cad362679/pkgs/by-name/ap/apple-sdk/setup-hooks/sdk-hook.sh

If you _really_ need to ensure that derivations using your package as a dependency use at least a certain version, you can add it as a `propagatedBuildInput`. If your package is expected to be added as a `nativeBuildInput`, use `depsTargetTargetPropagated` instead.

However, other than compilers, it’s usually a bad idea to propagate the SDK. It becomes part of your package’s public API, making changing the propagated SDK version a potentially breaking change. (The current version of the documentation suggests otherwise, but it is being revised to reflect this new guidance.)
