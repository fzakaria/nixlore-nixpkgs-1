From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.textual: skip failing tests on darwin
Date: Fri, 14 Feb 2025 11:04:10 +0000
Message-ID: <381825.c2658998324@nixpkgs.nixlore.dev>
In-Reply-To: <381825@nixpkgs.nixlore.dev>
References: <381825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381825#issuecomment-2658998324
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage Yesterday I didn't pay attention that you made it darwin only, is there a specific reason?
> 
> These tests are also flaky on linux, this time I tried to build it and failed, second time it worked, then I can reproduce the failure with `--rebuild`. It's also red on hydra:
> 
> ![2025-02-14_11-56](https://private-user-images.githubusercontent.com/29818440/413279709-ef0edf8f-3411-4dca-91d4-c7c396a2dd87.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3Mzk1MzEzMDEsIm5iZiI6MTczOTUzMTAwMSwicGF0aCI6Ii8yOTgxODQ0MC80MTMyNzk3MDktZWYwZWRmOGYtMzQxMS00ZGNhLTkxZDQtYzdjMzk2YTJkZDg3LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTAyMTQlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwMjE0VDExMDMyMVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTQzNTMzNWZlMjY3Y2EyODA3Mjc3NTA5OWE5NThjNjY2NDRhMmE3ODk0ZDQ1YTU4NGVlN2JkMTRhNDE3ODczYTkmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.drQEtKOlPVtaY6QFXAHnJN1yc5uK0lFivknqL9RysmM)
> 
> I suspect the tests passing has to do with CPU load, as running only the failing tests will make them pass pretty much every time.
> 
> Edit: I'm working on it

Thanks for the report, I didn't notice any linux failure during my testing.
I opened https://github.com/NixOS/nixpkgs/pull/382008.
