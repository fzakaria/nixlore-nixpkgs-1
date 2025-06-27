From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: 1.4.3 -> 1.5.0
Date: Fri, 27 Jun 2025 17:13:11 +0000
Message-ID: <419099.c3013835953@nixpkgs.nixlore.dev>
In-Reply-To: <419099@nixpkgs.nixlore.dev>
References: <419099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419099#issuecomment-3013835953
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When running, the following logs appear
> 
> ```
> Error loading preset image /be/alexandervanhee/gradia/images/preset1.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
> Error loading preset image /be/alexandervanhee/gradia/images/preset2.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
> Error loading preset image /be/alexandervanhee/gradia/images/preset3.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
> Error loading preset image /be/alexandervanhee/gradia/images/preset4.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
> Error loading preset image /be/alexandervanhee/gradia/images/preset5.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
> Error loading preset image /be/alexandervanhee/gradia/images/preset6.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
> ```
> 
> The preset-chooser is not showing the presets (even if they work; you can select them blindly and they're then applied)
> ## Nixpkgs
> 
> ![Bildschirmfoto vom 2025-06-22 23-17-56](https://private-user-images.githubusercontent.com/80521473/457682653-de0299c2-51c5-4f0c-b421-9aeffda6ef49.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTEwMzQ3MDgsIm5iZiI6MTc1MTAzNDQwOCwicGF0aCI6Ii84MDUyMTQ3My80NTc2ODI2NTMtZGUwMjk5YzItNTFjNS00ZjBjLWI0MjEtOWFlZmZkYTZlZjQ5LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA2MjclMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwNjI3VDE0MjY0OFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWI5MzY1NDcxMWQxY2M2Zjg2MGZjNzcyNDdhY2EwNTY2NGZhYmQ0NzYzMzhhZjk2OTQ2ZDM0MDAwY2M2YTY4NTImWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.LNr5GGYN0T5k1IfkSuLbB2Ayg7uWemkIRu97GV2Nyco)
> ## Flatpak
> 
> ![Bildschirmfoto vom 2025-06-27 19-14-52](https://private-user-images.githubusercontent.com/80521473/460062689-aee77964-2720-4342-b70a-83f53e7cca90.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTEwNDQ4MjEsIm5iZiI6MTc1MTA0NDUyMSwicGF0aCI6Ii84MDUyMTQ3My80NjAwNjI2ODktYWVlNzc5NjQtMjcyMC00MzQyLWI3MGEtODNmNTNlN2NjYTkwLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA2MjclMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwNjI3VDE3MTUyMVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWUyYTY1Njg0NTljNmE4YjM3MTVjNDhhNjc1MDlmMzI3MmU3ZDE3YzdkMWJiYTBhYWVlZGNjYzFjODhjZWYyYTImWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.Bw8McxYlAdPNd6IL-PPjtde-4CT-hKJ1vq7Xdy14Ysc)

This is fixed now. I looked how other programs set `GDK_PIXBUF_MODULE_FILE` and adopted [tuba's approach](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/tu/tuba/package.nix).
