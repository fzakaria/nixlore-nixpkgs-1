From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Sat, 04 Oct 2025 18:00:25 +0000
Message-ID: <417836.c3368448525@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#issuecomment-3368448525
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By inserting the line `import sys; print(sys.path)` dynamically into one of the test modules and disabling pytest capturing with `pytestFlags = [ "-s" ]`, we can see that the first element happen to be `'/build/source'`.

which tests are you running. Maybe there exists tests right under /build/source, hence pytest will append the directory
containing test file to sys.path ?
