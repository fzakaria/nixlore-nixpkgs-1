From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rar: 6.21 -> 6.24
Date: Mon, 08 Jan 2024 16:06:05 +0000
Message-ID: <279608.c1881369259@nixpkgs.nixlore.dev>
In-Reply-To: <279608@nixpkgs.nixlore.dev>
References: <279608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279608#issuecomment-1881369259
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fetch latest version:
> 
> ```shell
> curl https://www.rarlab.com/download.htm | grep '/rar' | grep -v -e 'b[0-9]*' | grep tar.gz | sed 's;.*-\([0-9]\)\([0-9]*\)\.tar\.gz.*;\1.\2;' | uniq
> ```
> 
> ![image](https://private-user-images.githubusercontent.com/15693688/294942828-76203802-2c71-4339-b02a-e8b4f85e02cb.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MDQ3MzAxODQsIm5iZiI6MTcwNDcyOTg4NCwicGF0aCI6Ii8xNTY5MzY4OC8yOTQ5NDI4MjgtNzYyMDM4MDItMmM3MS00MzM5LWIwMmEtZThiNGY4NWUwMmNiLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDAxMDglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwMTA4VDE2MDQ0NFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTk4MDMzYzkzNGM3NTQ0ZmZiMDZkYjM4ODM3ZDZiMmVjMmY2NmJhODZlNjFhYTlkODlkNjVlNWYxNTA5Zjk5OTImWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.GNnEvPBHztzB8SblU8kGo9sV-4dSAQkZiPWGNgKkIA0)
> 
> And `update-source-version` from `pkgs.common-updater-scripts` can simplify this hash change process.

Thanks. I added my own version using `pup` and `awk` since I think the script needs to be resilient against changes in the page format.
