From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] adjustor: init at 3.6.1
Date: Tue, 30 Sep 2025 08:29:39 +0000
Message-ID: <347279.c3350660014@nixpkgs.nixlore.dev>
In-Reply-To: <347279@nixpkgs.nixlore.dev>
References: <347279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347279#issuecomment-3350660014
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I run a newer version based on this, and it doesn't seem to have sufficient permissions to do its job.
> 
> ![image](https://private-user-images.githubusercontent.com/125963674/460228232-0dd74c7a-61a0-4822-ae6e-200bd2cba5e3.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTkyMjExNzIsIm5iZiI6MTc1OTIyMDg3MiwicGF0aCI6Ii8xMjU5NjM2NzQvNDYwMjI4MjMyLTBkZDc0YzdhLTYxYTAtNDgyMi1hZTZlLTIwMGJkMmNiYTVlMy5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjUwOTMwJTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI1MDkzMFQwODI3NTJaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT00NjllNmY4NTMxZjk0ZGRjZTJhZjUzYjMxY2JjZDA4MTUxZTllYWZmZTcyZjA1MzM0NDFmNjk4OGM0NzQ0NTMzJlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCJ9.K_OwvY7neQ3gtkys1bkbazE6ZzpvYBtsnOx3zXeoUtM)

The problem you're facing is that you need the acpi_call module enabled:

```
# needed for tdp adjustor
boot.extraModulePackages = [ config.boot.kernelPackages.acpi_call ];
```

Hope this helps!
