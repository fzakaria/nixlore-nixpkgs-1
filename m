From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernel/common-config: add MEM_ALLOC_PROFILING by default
Date: Mon, 27 May 2024 21:40:28 +0000
Message-ID: <315100.c2134071604@nixpkgs.nixlore.dev>
In-Reply-To: <315100@nixpkgs.nixlore.dev>
References: <315100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315100#issuecomment-2134071604
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Even when disabled by default, there appears to be a significant performance overhead, I don't think this should be enabled:
> > > ![image](https://private-user-images.githubusercontent.com/24614168/334151703-a5ac98dc-7826-47e3-883a-b475035acfa1.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTY4MzUxNzUsIm5iZiI6MTcxNjgzNDg3NSwicGF0aCI6Ii8yNDYxNDE2OC8zMzQxNTE3MDMtYTVhYzk4ZGMtNzgyNi00N2UzLTg4M2EtYjQ3NTAzNWFjZmExLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA1MjclMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwNTI3VDE4MzQzNVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWUyOThlNTQ5NGU3OTE4NWU5NmZmODljZmU0MzI0NzQzM2E2YTExZWNlYzRhZmNkNDc2Njg0MDRmN2Y5NmJiNGImWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.zoM3wtGUgiSjJLCm-rQ9ockiVySUuN0qV3i8KvUUjcY)
> > > https://lwn.net/Articles/948695/
> > 
> > Could you clarify the performance overhead you are seeing?
> 
> When the kernel is built with CONFIG_MEM_ALLOC_PROFILING but it is not enabled by default, there is a 24.33% overhead for kmalloc calls compared with a normal kernel.
> When the kernel is build CONFIG_MEM_ALLOC_PROFILING and CONFIG_MEM_ALLOC_PROFILING_BY_DEFAULT, the kmalloc overhead is 40.01% and the pgalloc is 14.43% compared to a normal kernel.

Are you aware that our kernel ships with MEMCG? What is a normal kernel?

Just to understand your concerns, it would be great if you could provide clear workloads where this patch gives you clear negative performance impact. Otherwise, I am not sure I understand what you posted about performance overhead. It seems to me that you are mixing up things.
