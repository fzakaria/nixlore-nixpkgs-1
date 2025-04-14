From: "cornedor" <cornedor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-ctypes: cannot build (Do not inherit LC_CTYPE from environment [tests/lc_ctype_inheritance.phpt])
Date: Mon, 14 Apr 2025 11:10:04 +0000
Message-ID: <398486.c2801352500@nixpkgs.nixlore.dev>
In-Reply-To: <398486@nixpkgs.nixlore.dev>
References: <398486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398486#issuecomment-2801352500
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to do the same using C++ with my very limited knowledge of the language and this setup, but it seems to have the same behavior if I set the locale to C.UTF-8.
```c++
#include <iostream>
#include <clocale>
#include <cctype>
#include <cstring>

int main() {
    // Create a string with the character \xe4 (ä)
    const unsigned char test_char = '\xe4';

    const char* result = std::setlocale(LC_CTYPE, "C");
    std::cout << "setlocale(LC_CTYPE, \"C\") returned: " << (result ? result : "NULL") << std::endl;

    // Check if the character is lowercase using ctype
    bool is_lower = islower(test_char);
    std::cout << "islower(\"\\xe4\") returned: " << (is_lower ? "true" : "false") << std::endl;

    const char* result2 = std::setlocale(LC_CTYPE, "C.UTF-8");
    std::cout << "setlocale(LC_CTYPE, \"C.UTF-8\") returned: " << (result2 ? result2 : "NULL") << std::endl;

    // Check if the character is lowercase using ctype
    bool is_lower2 = islower(test_char);
    std::cout << "islower(\"\\xe4\") returned: " << (is_lower2 ? "true" : "false") << std::endl;

    return 0;
}

```
```
setlocale(LC_CTYPE, "C") returned: C
islower("\xe4") returned: false
setlocale(LC_CTYPE, "C.UTF-8") returned: C.UTF-8
islower("\xe4") returned: true
```
EDIT: This looks fine, ä is lower case.
