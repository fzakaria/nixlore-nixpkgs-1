From: "filips123" <filips123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxpwa : No such file or directory (os error 2)
Date: Sun, 14 Apr 2024 08:07:52 +0000
Message-ID: <302431.c2053956619@nixpkgs.nixlore.dev>
In-Reply-To: <302431@nixpkgs.nixlore.dev>
References: <302431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302431#issuecomment-2053956619
X-GitHub-Login: filips123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Permissions look fine, so I don't know what's the issue. Maybe the package maintainers can take a look at this. I will maybe take a look at this in the future, but I currently don't have time and any NixOS installation, so unfortunately it may take a while.

Also, a bit more details: Considering that "Launching the web app" gets printed, the launching should have been executed at least [until here](https://github.com/filips123/PWAsForFirefox/blob/0c9e7ac945364dd5b86bcb4f4d6d1d8212e13ca7/native/src/console/site.rs#L129). The [`site.launch`](https://github.com/filips123/PWAsForFirefox/blob/0c9e7ac945364dd5b86bcb4f4d6d1d8212e13ca7/native/src/components/site.rs#L177-L219) was probably also executed, as it doesn't contain any calls that could fail (except launching the runtime at the end). So, the only place where this error could happen is [`runtime.run`](https://github.com/filips123/PWAsForFirefox/blob/0c9e7ac945364dd5b86bcb4f4d6d1d8212e13ca7/native/src/components/runtime.rs#L371-L388).

(Also, I should probably improve these error messages to tell more precisely where the error happened and which file didn't exist... I will try to improve this in the future.)
